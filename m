From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adl: 3.0.1 -> 3.2.8
Date: Wed, 05 Jun 2024 12:41:21 +0000
Message-ID: <276845.c2149750569@nixpkgs.nixlore.dev>
In-Reply-To: <276845@nixpkgs.nixlore.dev>
References: <276845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276845#issuecomment-2149750569
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

doesn't build due to failure in `animdl`:
```
animdl> Executing pythonRuntimeDepsCheck
animdl> Checking runtime dependencies for animdl-1.7.27-py3-none-any.whl
animdl>   - comtypes not installed
animdl>   - httpx<0.24.0,>=0.23.0 not satisfied by version 0.27.0
animdl>   - lxml==4.9.1 not satisfied by version 5.1.0
animdl>   - packaging<24,>=22 not satisfied by version 24.0
animdl>   - pycryptodomex<3.15.0,>=3.14.1 not satisfied by version 3.20.0
animdl>   - regex<2022.11.0,>=2022.10.31 not satisfied by version 2023.12.25
animdl>   - rich<13.3.4,>=13.3.1 not satisfied by version 13.7.1
animdl>   - tqdm<4.66.0,>=4.62.3 not satisfied by version 4.66.4
animdl>   - yarl<1.9.0,>=1.8.1 not satisfied by version 1.9.4
```
