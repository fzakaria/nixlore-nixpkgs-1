From: "hehongbo" <hehongbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/xen: init guest-agent module
Date: Mon, 27 Oct 2025 10:48:44 +0000
Message-ID: <341129.r3382761793@nixpkgs.nixlore.dev>
In-Reply-To: <341129@nixpkgs.nixlore.dev>
References: <341129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341129#pullrequestreview-3382761793
X-GitHub-Login: hehongbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So far I can confirm that the guest agent works, and I can see information like IP address on Dom0 via `xenstore-ls`.

Sorry for the late response, I had a bad week and I thought I would use my weekend trying to prove these modules can work, and figuring out if they can be autoloaded instead of enforced. However, some of them require setups which we don't have yet (TPM stubdom for vTPM?), and after struggling to make p9 work, I thought I'd better leave my opinion here and request for comments: does anyone know how to deploy these modules' corresponding feature, or are they needed in current setups if any (like, Qubes)?

Meanwhile, I’m also okay with merging this as a baseline and iterating later.
