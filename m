From: "galderz" <galderz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] temurin-{,jre-}bin-24: init at 24.0.0
Date: Tue, 29 Apr 2025 04:52:18 +0000
Message-ID: <397042.c2837445361@nixpkgs.nixlore.dev>
In-Reply-To: <397042@nixpkgs.nixlore.dev>
References: <397042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397042#issuecomment-2837445361
X-GitHub-Login: galderz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added the changes [dtomvan](https://github.com/dtomvan) requested and amended the commit message as requested.

> I'm not sure if there are any special rules here, but 24.0.0 is not a valid OpenJDK version. The version is just 24. See https://openjdk.org/jeps/322
> 
> > A version number never has trailing zero elements. If an element and all those that follow it logically have the value zero then all of them are omitted.

@SirYwell are you suggesting any specific changes to this PR? I don't understand
