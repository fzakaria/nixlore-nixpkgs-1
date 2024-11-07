From: "andresgongora" <andresgongora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bambu-studio: fix build deps
Date: Thu, 07 Nov 2024 16:47:11 +0000
Message-ID: <354265.c2462735526@nixpkgs.nixlore.dev>
In-Reply-To: <354265@nixpkgs.nixlore.dev>
References: <354265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354265#issuecomment-2462735526
X-GitHub-Login: andresgongora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Atemu, @sternenseemann : Hi, I believe you were working on this earlier today. For some reason, it wouldn't compile on my machine anymore. Adding the changes in this MR seem to fix the issue - I hope I haven't created a duplicate MR.

I'm not 100% sure about the `slic3r`dependency, I got a few complaints from the compiler that went away by adding it. I can edit the MR if it's better to remove it. This is my very first MR to nixpkgs :)

In any case, thank you for fixing this package, I've been trying for a while now getting it to compile with the openCV dependencies. Looking forward to printing!
