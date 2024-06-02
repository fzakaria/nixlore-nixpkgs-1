From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adwaita-icon-theme: 46.0 -> 46.2
Date: Sun, 02 Jun 2024 16:04:24 +0000
Message-ID: <316416.c2143913318@nixpkgs.nixlore.dev>
In-Reply-To: <316416@nixpkgs.nixlore.dev>
References: <316416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316416#issuecomment-2143913318
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is not clear to me what marking the theme as `Hidden` will actually do in different libraries and apps. According to the [spec](https://specifications.freedesktop.org/icon-theme-spec/icon-theme-spec-latest.html#idm46301978638288), it is supposed to hide it from selection but what should a settings app display in the case such theme is selected/enabled by default. Looks like GNOME Tweaks, at least, only checks for presence of `index.theme` file so `Hidden` key is ignored.
