From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.ultralytics: 8.3.92 -> 8.3.94
Date: Fri, 21 Mar 2025 20:51:52 +0000
Message-ID: <391884.c2744424226@nixpkgs.nixlore.dev>
In-Reply-To: <391884@nixpkgs.nixlore.dev>
References: <391884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391884#issuecomment-2744424226
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test failure on darwin:
```
> FAILED tests/test_python.py::test_track_stream - ModuleNotFoundError: No module named 'lap'
```
