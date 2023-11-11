From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: deduplicate the native and cross bootstraps
Date: Sat, 11 Nov 2023 14:41:32 +0000
Message-ID: <263684.c1806834094@nixpkgs.nixlore.dev>
In-Reply-To: <263684@nixpkgs.nixlore.dev>
References: <263684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263684#issuecomment-1806834094
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m not suggesting to add it to the scope of this issue, but I’m watching it with interest from the Darwin side to see if there’s anything that can be brought over. I have plans for Darwin cross in 24.05, and one of the major pains with fixing it is how the stdenv and cross bootstraps are so different.
