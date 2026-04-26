From: "henningphan" <henningphan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feat: support providing a secret file to frp service
Date: Sun, 26 Apr 2026 20:46:46 +0000
Message-ID: <391108.c4322964407@nixpkgs.nixlore.dev>
In-Reply-To: <391108@nixpkgs.nixlore.dev>
References: <391108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391108#issuecomment-4322964407
X-GitHub-Login: henningphan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you point me where you could read the token from a file, or do you mean this https://github.com/fatedier/frp#split-configures-into-different-files ?

Looking at the frp history it seems to have been there since I made this post. I dont remember the exact use case and I wouldnt be surprised that you missed the split configuration file option, and then loadcredentials would have been enough.

I believe though I was hopinging for something like auth.token = read_content_from_file(...) which frp to my knowledge doesnt provide.
