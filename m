From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librechat: init at 0.7.7
Date: Mon, 31 Mar 2025 11:18:11 +0000
Message-ID: <393133.c2765925001@nixpkgs.nixlore.dev>
In-Reply-To: <393133@nixpkgs.nixlore.dev>
References: <393133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393133#issuecomment-2765925001
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@markus1189 this actually works as intended, the error you are experiencing is documented here:
https://www.librechat.ai/docs/configuration/dotenv#credentials-configuration

> Warning: If you don’t set CREDS_KEY and CREDS_IV, the app will crash on startup.

Also, the server does not have a `--help` parameter, consult the upstream docs instead (or wait for my separate module PR)
