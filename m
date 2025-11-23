From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: avoid qt&kde dev dependencies when build with kdeIntegration
Date: Sun, 23 Nov 2025 03:01:44 +0000
Message-ID: <338498.c3567413412@nixpkgs.nixlore.dev>
In-Reply-To: <338498@nixpkgs.nixlore.dev>
References: <338498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338498#issuecomment-3567413412
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I really don't trust that sed incantation tbh.

I replaced that and we now properly fill the envs used in the configure script.
