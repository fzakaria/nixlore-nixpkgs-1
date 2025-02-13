From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.ipylab: init at 1.0.0
Date: Thu, 13 Feb 2025 17:45:12 +0000
Message-ID: <381707.c2657325799@nixpkgs.nixlore.dev>
In-Reply-To: <381707@nixpkgs.nixlore.dev>
References: <381707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381707#issuecomment-2657325799
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weirdly, the `_version.py` file seems to be missing from the darwin archives:
```
ModuleNotFoundError: No module named 'ipylab._version'
```
