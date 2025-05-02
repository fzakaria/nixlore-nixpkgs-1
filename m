From: "JackPala" <JackPala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: brave: no hardware acceleration for nvidia
Date: Fri, 02 May 2025 20:28:50 +0000
Message-ID: <401907.c2848062769@nixpkgs.nixlore.dev>
In-Reply-To: <401907@nixpkgs.nixlore.dev>
References: <401907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401907#issuecomment-2848062769
X-GitHub-Login: JackPala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@VeilSilence  I WAS able to get it to hardware accelerate using your flags if I set the preferred ozone platform back to default, but doing so causes a previous bug to surface in which window resizing completely breaks in wayland, rendering the browser impossible to use
