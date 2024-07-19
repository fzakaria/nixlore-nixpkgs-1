From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xev{d,e}: Fix darwin build
Date: Fri, 19 Jul 2024 13:01:11 +0000
Message-ID: <328422.rc1684346918@nixpkgs.nixlore.dev>
In-Reply-To: <328422.r2188180704@nixpkgs.nixlore.dev>
References: <328422@nixpkgs.nixlore.dev> <328422.r2188180704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328422#discussion_r1684346918
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xevd/0001-xevdm_util-Avoid-skipping-cnt_tmp-values.patch b/pkgs/by-name/xe/xevd/0001-xevdm_util-Avoid-skipping-cnt_tmp-values.patch

I’d like to drop this, if you‘re okay with that. It might be a bug, but if so it’s upstream’s existing bug that isn’t related to these issues, and I don’t think any of us feel confident enough to review it ourselves.
