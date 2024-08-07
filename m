From: "futile" <futile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-town: 14.2.2 -> 15.0.0
Date: Wed, 07 Aug 2024 19:18:48 +0000
Message-ID: <332278.c2274181764@nixpkgs.nixlore.dev>
In-Reply-To: <332278@nixpkgs.nixlore.dev>
References: <332278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332278#issuecomment-2274181764
X-GitHub-Login: futile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM but can this be updated to 15.0.0?

Ty for mentioning that there was another release in the mean time! And looks like we can just upgrade to 15.0.0, yup :)

Edit: Also, is it possible to merge without waiting for the `aarch64-darwin` CI build? That didn't happen within ~3 days, and since previous versions worked fine, I'd say it's ok to update and see if any problems happen afterwards. Also takes some load of that specific CI setup.
