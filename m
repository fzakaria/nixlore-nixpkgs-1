From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update request: hardinfo 0.x -> 2.x (new upstream)
Date: Fri, 23 Aug 2024 22:55:02 +0000
Message-ID: <323355.c2307902506@nixpkgs.nixlore.dev>
In-Reply-To: <323355@nixpkgs.nixlore.dev>
References: <323355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323355#issuecomment-2307902506
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor Rebased and updated the pr with your diff (using latest commit)

Without `wrapGAppsHook`, I get `No GSettings schemas are installed on the system` at startup.

![image](https://github.com/user-attachments/assets/1af092b3-43e8-4e4d-b464-de0ef217eca9)
