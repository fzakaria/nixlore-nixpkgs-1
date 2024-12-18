From: "Noodlez1232" <Noodlez1232@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Electron apps to be built from source
Date: Wed, 18 Dec 2024 01:09:14 +0000
Message-ID: <296939.c2550048015@nixpkgs.nixlore.dev>
In-Reply-To: <296939@nixpkgs.nixlore.dev>
References: <296939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296939#issuecomment-2550048015
X-GitHub-Login: Noodlez1232
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`thedesk` may not be possible to package due to dependency errors. Maybe it would be able to be patched, but I doubt it. Specifically, `electron-window-state` is unable to find its dependency `jsonfile` for some odd reason.
I cannot find any info, but I do have my current progress here [in an in-progress fork](https://github.com/Noodlez1232/nixpkgs/tree/thedesk-source).

Maybe I could get some help from somebody more experienced in this?
