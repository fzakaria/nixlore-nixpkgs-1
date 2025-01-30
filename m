From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sillytavern: init at 1.13.0
Date: Thu, 30 Jan 2025 03:08:39 +0000
Message-ID: <370468.c2623420165@nixpkgs.nixlore.dev>
In-Reply-To: <370468@nixpkgs.nixlore.dev>
References: <370468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370468#issuecomment-2623420165
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@reactorhype You need to copy `config.yaml` from `default/` directory then set `cookieSecret` in the `config.yaml` rather than create an `config.yaml` containing only `dataRoot`, `cookieSecret` and `whitelistMode`.

Then run sillytavern with `--dataRoot` flag will work.
