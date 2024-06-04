From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon's global QT_QPA_PLATFORMTHEME affects other environments, breaks Lomiri
Date: Tue, 04 Jun 2024 02:45:21 +0000
Message-ID: <316991.c2146465857@nixpkgs.nixlore.dev>
In-Reply-To: <316991@nixpkgs.nixlore.dev>
References: <316991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316991#issuecomment-2146465857
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ...but then this breaks how Qt apps are displayed in Pantheon.

Ugh, we can call it "leave the decision to user" 🙃

*P.s.: I mentioned the Qt status quo in https://github.com/elementary/default-settings/pull/295, and it looks like they really only want to support the [`xdgdesktopportal`](https://invent.kde.org/qt/qt/qtbase/-/tree/6.6/src/plugins/platformthemes/xdgdesktopportal) theme (well, there is the elementary-files file chooser), though I guess doing that globally can lead to [another bad story](https://github.com/elementary/default-settings/pull/215)* 🙃
