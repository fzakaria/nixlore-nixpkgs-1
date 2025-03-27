From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nixpkgs/master krdp after changes to freerdp
Date: Thu, 27 Mar 2025 11:01:32 +0000
Message-ID: <393684.c2757615994@nixpkgs.nixlore.dev>
In-Reply-To: <393684@nixpkgs.nixlore.dev>
References: <393684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393684#issuecomment-2757615994
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, i am aware krdp and krdc currently fail.
https://invent.kde.org/plasma/krdp/-/merge_requests/69 cleanly backports to fix krdp, krdc is a bit more complex.
I am sorry, this is totally my fault!
