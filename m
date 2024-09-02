From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fonts broken for some applications
Date: Mon, 02 Sep 2024 04:09:41 +0000
Message-ID: <338933.c2323775965@nixpkgs.nixlore.dev>
In-Reply-To: <338933@nixpkgs.nixlore.dev>
References: <338933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338933#issuecomment-2323775965
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

a simple workaround for this is setting `FONTCONFIG_FILE` and `FONTCONFIG_PATH` in `environment.sessionVariables`.

(Even with this workaround, some applications still doesn't fully work, like `librewolf`. I don't know what's causing it.)
