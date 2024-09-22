From: "LuNeder" <LuNeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alvr: build from source
Date: Sun, 22 Sep 2024 19:06:25 +0000
Message-ID: <308097.c2366919844@nixpkgs.nixlore.dev>
In-Reply-To: <308097@nixpkgs.nixlore.dev>
References: <308097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308097#issuecomment-2366919844
X-GitHub-Login: LuNeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also what options do you currently have enabled in ALVR? Posting my ALVR session file to show what I have enabled
> [session.json](https://github.com/user-attachments/files/17090747/session.json)

You've got software encoding off and software decoding on. You need the other way around: software encoding on and software decoding off. 

Hardware encoding was crashing on nvidia (the reason it isn't crashing for you might be the lack of cudaSupport), and software decoding gives me an errorless black screen similar to the one you're experiencing.



> Here's mine: [session.json](https://github.com/user-attachments/files/17090876/session.json)
