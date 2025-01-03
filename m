From: "lanice" <lanice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dashy-ui: The engine "node" is incompatible with this module.
Date: Fri, 03 Jan 2025 02:25:11 +0000
Message-ID: <370453.c2568618831@nixpkgs.nixlore.dev>
In-Reply-To: <370453@nixpkgs.nixlore.dev>
References: <370453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370453#issuecomment-2568618831
X-GitHub-Login: lanice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main error mentions a node incompatibility:
> error dashy@3.1.1: The engine "node" is incompatible with this module. Expected version ">=16.0.0 <21.6.2". Got "22.11.0"

This happend IIRC after a flake update at some point, before which dashy built fine for me. Could it be that it's relying on some system version of node that just got upgraded to 22 recently?
