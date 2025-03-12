From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mpvScripts.youtube-chat: refactor
Date: Wed, 12 Mar 2025 17:49:04 +0000
Message-ID: <388473.c2718662941@nixpkgs.nixlore.dev>
In-Reply-To: <388473@nixpkgs.nixlore.dev>
References: <388473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388473#issuecomment-2718662941
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Output looks suspicous. Wouldn't this conflict with other scripts? 

Thanks for the catch!  :heart: 

`scriptName` implicitly became `.` because it was inferred from `scriptPath`.  ~~I'm going to fix that oversight in `buildLua`.~~
(Nevermind, there's no tidy way to do it in `buildLua`)
