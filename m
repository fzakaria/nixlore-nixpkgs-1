From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] libxml2: split to multiple versions, init libxml2_13, add patch for 5 CVEs
Date: Wed, 16 Jul 2025 23:44:36 +0000
Message-ID: <421740.c3081810854@nixpkgs.nixlore.dev>
In-Reply-To: <421740@nixpkgs.nixlore.dev>
References: <421740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421740#issuecomment-3081810854
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also: #425863 Four new CVEs, i assume most affect the old 2.13.8 version...
> 
> [CVE-2025-49794](https://github.com/advisories/GHSA-qg4c-8pj4-qgw2), [CVE-2025-49796](https://github.com/advisories/GHSA-83xx-9f6p-vwfj): https://gitlab.gnome.org/GNOME/libxml2/-/commit/f7ebc65f05bffded58d1e1b2138eb124c2e44f21 [CVE-2025-49795](https://github.com/advisories/GHSA-gg7j-w83p-fxr9): https://gitlab.gnome.org/GNOME/libxml2/-/commit/c24909ba2601848825b49a60f988222da3019667 [CVE-2025-6170](https://github.com/advisories/GHSA-6qrf-r65h-2r77): https://gitlab.gnome.org/GNOME/libxml2/-/commit/c340e419505cf4bf1d9ed7019a87cc00ec200434
> 
> We could pick all those, or we could give up and mark the thing vulnerable. I am not sure how maintainable this effort is tbh...

Done
