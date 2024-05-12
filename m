From: "saikatdas0790" <saikatdas0790@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: BUG: "winegstreamer: failed to create decodebin, are 64-bit GStreamer "base" plugins installed?" Seeing this error with Bottles when running a game
Date: Sun, 12 May 2024 15:05:26 +0000
Message-ID: <311004.c2106284346@nixpkgs.nixlore.dev>
In-Reply-To: <311004@nixpkgs.nixlore.dev>
References: <311004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311004#issuecomment-2106284346
X-GitHub-Login: saikatdas0790
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What Wine version are you using? (And is it from the system?)

When you say Wine version, you mean the Runner, right? Because I don't specifically choose Wine, it's whatever is the default being used by Bottles as part of this Runner that I'm using. It's `soda-9.0.1`, the latest.
![image](https://github.com/NixOS/nixpkgs/assets/7412443/61232f7a-acca-4b0d-9fd8-a78677e35154)

> Is there any change if you set the environment variable `BOTTLES_USE_SYSTEM_GSTREAMER`?
> Could I have more logs?

I set it by running the bottles app from a terminal and that is how I've been looking at logs data. Attaching screenshots of the entire log. 
![image](https://github.com/NixOS/nixpkgs/assets/7412443/666c7473-56ce-42e0-aa5b-1548c739e0e4)
![image](https://github.com/NixOS/nixpkgs/assets/7412443/7648a2ba-5c82-4bbf-9e5c-c9eb8ab2be29)
![image](https://github.com/NixOS/nixpkgs/assets/7412443/7697c713-9b9a-452d-bda7-534b8bbbfe43)
![image](https://github.com/NixOS/nixpkgs/assets/7412443/77bf70ff-1e01-4ff3-afab-221fa5c74094)

- You'll notice at the top that I started the bottles program with the variable set. 
- And at the very bottom the same error logs
- And no videos in game

@SuperSamus 
Let me know if there's any additional information I can provide. Thank you for the help 🙂
