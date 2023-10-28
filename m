From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt5.qtbase: switch to overrideSDK
Date: Sat, 28 Oct 2023 15:36:20 +0000
Message-ID: <263878.c1783850619@nixpkgs.nixlore.dev>
In-Reply-To: <263878@nixpkgs.nixlore.dev>
References: <263878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263878#issuecomment-1783850619
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Emmm, `qt5.qttranslations` does not evaluate now.

Also, `ofborg-eval` suggests that `null` cannot reside in `buildInputs`, which I cleaned up a bit in #263964.
