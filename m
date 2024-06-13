From: "eduarrrd" <eduarrrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hostname being set too late during bootup causes mismatching log metadata.
Date: Thu, 13 Jun 2024 08:47:49 +0000
Message-ID: <318907.c2165027860@nixpkgs.nixlore.dev>
In-Reply-To: <318907@nixpkgs.nixlore.dev>
References: <318907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318907#issuecomment-2165027860
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(So, setting /etc/hostname in the initrd works. Every message from that boot has the correct hostname.)

I was also thinking about your folks' usecase some more, and was wondering about one thing ... how are you approaching the UKI/secureboot? None of the mentioned approaches work for that, right?
