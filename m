From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squid: make esi configurable
Date: Fri, 24 Jan 2025 08:28:39 +0000
Message-ID: <376163.c2611941280@nixpkgs.nixlore.dev>
In-Reply-To: <376163@nixpkgs.nixlore.dev>
References: <376163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376163#issuecomment-2611941280
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it has a large impact group size either way, but OK to protect reverse-proxy Squid users who don't know Squid has ESI from ESI injections as a separate subclass of XSS.
