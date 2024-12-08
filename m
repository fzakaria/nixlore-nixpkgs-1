From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: 0.19 -> 0.22
Date: Sun, 08 Dec 2024 05:36:40 +0000
Message-ID: <350069.c2525427721@nixpkgs.nixlore.dev>
In-Reply-To: <350069@nixpkgs.nixlore.dev>
References: <350069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350069#issuecomment-2525427721
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I plan to give one more test in Beat Saber sometime tomorrow to be sure (I only tested with the wlx-overlay app). Shouldn't make a difference since that overlay connects up to WiVRn just fine but I want to make sure in case there's a crazy bug I hadn't noticed before (hopefully not! 😅)

Meant to comment earlier but I did test it in Beat Saber and found the service and UI are working good! Even the recentering the room finally works thanks to upstream fixing it 🎉  One note is that I couldn't test the passthrough streaming since I don't have a streaming set up. Other than that, the PR looks good to me to merge!
