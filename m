From: "ThibaultLemaire" <ThibaultLemaire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] linphone: 5.1.2 -> 5.2.6
Date: Tue, 17 Jun 2025 07:15:12 +0000
Message-ID: <414360.c2979212361@nixpkgs.nixlore.dev>
In-Reply-To: <414360@nixpkgs.nixlore.dev>
References: <414360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414360#issuecomment-2979212361
X-GitHub-Login: ThibaultLemaire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> WIll [5.x] still receive updates?

There is a 5.3 in the pipes, which will probably be the last 5.x and still receive fixes for some time after a full-featured 6.x is released. (Although that might depend on company priorities and resources)

> mbedtls 2 won't receive any more updates (see [release notes 2.28.10](https://github.com/Mbed-TLS/mbedtls/releases/tag/mbedtls-2.28.10))

I didn't know that. I will ask the relevant people.

> for belcard, my procedure works like this:
> * Open Linphone Desktop 5.2.6 tag
> * Follow [referenced Linphone SDK commit](https://gitlab.linphone.org/BC/public/linphone-sdk/-/tree/865f9ecb1edeae93730c7d7a415812c4b1b7df51)
> * Follow [referenced belcard commit](https://gitlab.linphone.org/BC/public/belcard/-/tree/135e55d092cae59e7c8c1dc93227a175cde4b44b)
> * Opening [referenced belcard commit](https://gitlab.linphone.org/BC/public/belcard/-/commit/135e55d092cae59e7c8c1dc93227a175cde4b44b) will list all tags which point to the referenced commit. Some of the projects have more tags referencing a commit, others have less, but all of them have 5.3.72 in common. So I understand it as the common ground for Linphone 5.2.6.
> 
> 
> However, let me know if you are fine with it or if you would like to keep using the commit IDs.

It's exactly what I meant. I'm happy that comment was of use! (Feel free to amend it if you think it could be clearer)
The only difference with my way is that when multiple tags point to the same commit I chose the highest, which is why I got confused. But your way is clearer in intent.
