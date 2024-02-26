From: "sochotnicky" <sochotnicky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mattermost-desktop 5.5.0 -> 5.6.0
Date: Mon, 26 Feb 2024 14:17:10 +0000
Message-ID: <275836.c1964251447@nixpkgs.nixlore.dev>
In-Reply-To: <275836@nixpkgs.nixlore.dev>
References: <275836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275836#issuecomment-1964251447
X-GitHub-Login: sochotnicky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As Electron fixes some CVEs very often should it be considered as security critical dependency? :))) Anyway, that's why I'm asking more experienced guys in nixpkgs internal cuisine.

Actually a very good point WRT security - I just checked https://www.electronjs.org/docs/latest/tutorial/electron-timelines#timeline and Electron 26 just went EOL a week ago. So one more reason to backport.
