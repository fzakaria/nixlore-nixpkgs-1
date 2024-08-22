From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextcloud adminPassFile
Date: Thu, 22 Aug 2024 07:08:20 +0000
Message-ID: <336415.c2303940206@nixpkgs.nixlore.dev>
In-Reply-To: <336415@nixpkgs.nixlore.dev>
References: <336415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336415#issuecomment-2303940206
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a look and the Nextcloud module and found lots of quoting (good). However:

* In, `mkExport = { arg, value }: "export ${arg}=${value}";`, should `${value}` be quoted?
* Do we know that Nextcloud itself handles a password that starts with a dash?
