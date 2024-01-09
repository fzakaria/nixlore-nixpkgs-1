From: "ashkitten" <ashkitten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] djgpp: disable strip phase
Date: Tue, 09 Jan 2024 21:10:45 +0000
Message-ID: <279685.c1883797876@nixpkgs.nixlore.dev>
In-Reply-To: <279685@nixpkgs.nixlore.dev>
References: <279685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279685#issuecomment-1883797876
X-GitHub-Login: ashkitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please add a note in the file that indicates the reason for disabling stripping.

done!

> Also, if this is for 486quake, note that i586 is hardcoded in the upstream djgpp (which I sed into 686 in the alternate version of this package)

this is known
