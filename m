From: "jayrahdevore" <jayrahdevore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-webui: init at 0.2.4
Date: Fri, 07 Jun 2024 20:13:40 +0000
Message-ID: <316248.c2155485099@nixpkgs.nixlore.dev>
In-Reply-To: <316248@nixpkgs.nixlore.dev>
References: <316248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316248#issuecomment-2155485099
X-GitHub-Login: jayrahdevore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First off -- thank you all for the work on this!  I was pleasantly surprised to see it in nixpkgs and it saves me from having to add another docker container.

I ended up running into the same issue as @Celibistrial .  Per @drupol 's comment above, I got it up and running by adding a few more environment variables.  I don't think these locations can be arbitrarily created and used due to service permissions, so I kept them to the runtime directory (this may not  the ideal place, I was just focused on getting up and running)
```
HF_HOME = ".";
SENTENCE_TRANSFORMERS_HOME = ".";
```
