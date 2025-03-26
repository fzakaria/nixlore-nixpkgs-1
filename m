From: "elfenermarcell" <elfenermarcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ed-odyssey-materials-helper: init at 2.156
Date: Wed, 26 Mar 2025 19:59:01 +0000
Message-ID: <389035.c2755616366@nixpkgs.nixlore.dev>
In-Reply-To: <389035@nixpkgs.nixlore.dev>
References: <389035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389035#issuecomment-2755616366
X-GitHub-Login: elfenermarcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ToasterUwU I added you as a maintainer.

I've made some changes and added a patch which should remove the url scheme settings, it is just set in the desktop file now. Also updated to the latest version and added wrapGAppsHook3 to make the file dialogs open reliably.
