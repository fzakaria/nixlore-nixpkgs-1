From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mattermost-desktop package GUI has broken
Date: Fri, 01 Dec 2023 21:09:33 +0000
Message-ID: <271449.c1836780405@nixpkgs.nixlore.dev>
In-Reply-To: <271449@nixpkgs.nixlore.dev>
References: <271449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271449#issuecomment-1836780405
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a known issue with electron apps, they dump their state in ~/.config... nothing to do afaik except fix it upstream (in electron, not nixpkgs)
