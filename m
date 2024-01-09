From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openai-whisper-cpp: 1.5.2 -> 1.5.4
Date: Tue, 09 Jan 2024 19:53:43 +0000
Message-ID: <279854.c1883686966@nixpkgs.nixlore.dev>
In-Reply-To: <279854@nixpkgs.nixlore.dev>
References: <279854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279854#issuecomment-1883686966
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No problem, remember you'll need to squash these commits down also. Something like below if you haven't done it before.
```
git reset --soft origin/master
git add .
git commit -m "openai-whisper-cpp: 1.5.2 -> 1.5.4"
git push -f
```
