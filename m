From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildsupport/php: add passthru.updateScript
Date: Thu, 09 May 2024 12:14:31 +0000
Message-ID: <310318.c2102549118@nixpkgs.nixlore.dev>
In-Reply-To: <310318@nixpkgs.nixlore.dev>
References: <310318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310318#issuecomment-2102549118
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar  sorry for closing the previous PR. I messed it up and was in a hurry so the fastest was to create a new one...

You said:
> This will clobber passthru attribute – remember {passthru.updateScript = …;} is syntactic sugar for { passthru = { updateScript = …; }; }`.

I think this is fixed now? Let me know what you think.
