From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenCL "Clover" Mesa drivers not being picked up by tooling
Date: Mon, 12 Aug 2024 17:56:33 +0000
Message-ID: <334189.c2284606005@nixpkgs.nixlore.dev>
In-Reply-To: <334189@nixpkgs.nixlore.dev>
References: <334189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334189#issuecomment-2284606005
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You want `hardware.opengl.extraPackages = [ mesa.opencl ]`
