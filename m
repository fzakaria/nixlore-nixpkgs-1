From: "Khenziii" <Khenziii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Sherloq
Date: Tue, 23 Jul 2024 21:33:30 +0000
Message-ID: <327905.c2246356279@nixpkgs.nixlore.dev>
In-Reply-To: <327905@nixpkgs.nixlore.dev>
References: <327905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327905#issuecomment-2246356279
X-GitHub-Login: Khenziii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream doesn't provide both `pyproject.toml` & `setup.py` (only `requirements.txt`), which makes me unable (afaik) to use `buildPythonApplication`.

I have already opened a [PR](https://github.com/GuidoBartoli/sherloq/pull/101) adding a minimal `pyproject.toml`, so now we have to wait..
