From: "m1dugh" <m1dugh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] globalprotect-openconnect_2: init at 2.3.9
Date: Tue, 29 Oct 2024 10:00:39 +0000
Message-ID: <350777.c2443761002@nixpkgs.nixlore.dev>
In-Reply-To: <350777@nixpkgs.nixlore.dev>
References: <350777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350777#issuecomment-2443761002
X-GitHub-Login: m1dugh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can remove the `gpclient` and `gpauth` packages, and I will change the previous patch note from your mr so that 
`globalprotect-openconnect -> globalprotect-openconnect_2`, I think it makes more sense to have it all packaged in the same place, but it is also true that gpservice is useless without the gui.
In my opinion, it is more consitent with what there was before to have a single package with all the components (except the unfree gui) inside, what do you think ?

If you are good with this, I remove the `gpclient` and `gpauth` packages + fix patch note and we are good to go.
