From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] mesa: 24.3.4 -> 25.0.1
Date: Tue, 04 Mar 2025 18:41:09 +0000
Message-ID: <383432.c2698569321@nixpkgs.nixlore.dev>
In-Reply-To: <383432@nixpkgs.nixlore.dev>
References: <383432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383432#issuecomment-2698569321
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, some Shenanigans(tm) later, I've basically achieved my goal of getting Mesa to be 1 rebuild. (it is technically 3, but 1 is primus, which is broken, and the other is xf86-video-vmware, which you should not be using). The changes to the Mesa package itself will also hopefully make sure that nothing picks up this dependency by accident.
