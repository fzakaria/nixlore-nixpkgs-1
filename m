From: "so-lar-is" <so-lar-is@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS module request: sunshine
Date: Thu, 07 Mar 2024 11:15:27 +0000
Message-ID: <293298.c1983291252@nixpkgs.nixlore.dev>
In-Reply-To: <293298@nixpkgs.nixlore.dev>
References: <293298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293298#issuecomment-1983291252
X-GitHub-Login: so-lar-is
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually started working on this a while ago. My module can create valid sunshine.conf and apps.json files (i.e. they work when I start sunshine manually) and open the necessary ports, however I couldn't get the systemd service to function properly. If I recall correctly, the issue was related to getting access to the screen.

Here is what I have so far, maybe it can help someone:
https://gist.github.com/so-lar-is/85cc71eff5d2cf4f5e362a2c17881302
