From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [python-updates] 2023/12/02 major updates (python312Packages, pythonRuntimeDepsCheckHook)
Date: Thu, 18 Jan 2024 16:45:37 +0000
Message-ID: <271586.c1898844021@nixpkgs.nixlore.dev>
In-Reply-To: <271586@nixpkgs.nixlore.dev>
References: <271586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271586#issuecomment-1898844021
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We arrive at the following using https://api.github.com/repos/rasterio/rasterio/releases and because we determine the highest version in `_determine_latest_version`.

```
print(_get_latest_version_github("python311Packages.rasterio", "rasterio", "", "1.3.8", "major"))
('4', '07j1fba1jm55qby0ljxmm983n229qgarjdm9gwyfzdq4cag0bvb0', 'release-test-')
```
