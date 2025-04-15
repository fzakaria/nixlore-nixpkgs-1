From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sooperlooper: unbreak, moderinize
Date: Tue, 15 Apr 2025 21:07:06 +0000
Message-ID: <398722.c2807513397@nixpkgs.nixlore.dev>
In-Reply-To: <398722@nixpkgs.nixlore.dev>
References: <398722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398722#issuecomment-2807513397
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh wait this is in a C++ file so it probably needs something else. I'm not a C++ dev but I think there is some vague standard in which 

* CFLAGS = flags for C files
* CXXFLAGS = flags for C++ files
* CPPFLAGS = flags for both

Though in classic fashion this is not always followed. Primarily around C++ and CPPFLAGS
