From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sunshine: Missing amd and intel gpu encoding deps
Date: Mon, 23 Sep 2024 20:59:03 +0000
Message-ID: <343169.c2369371100@nixpkgs.nixlore.dev>
In-Reply-To: <343169@nixpkgs.nixlore.dev>
References: <343169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343169#issuecomment-2369371100
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Redhawk18 it's not completely clear to me what issue you are experiencing -- from the logs you sent, VAAPI is being detected and used, which is what is used for hardware accelerated encoding on AMD and Intel -- essentially, the logs indicate that Sunshine is working as expected. are you having another issue outside of that?
