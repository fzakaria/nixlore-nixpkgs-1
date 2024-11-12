From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: New Darwin SDK pattern migration
Date: Tue, 12 Nov 2024 17:45:55 +0000
Message-ID: <354146.c2471190400@nixpkgs.nixlore.dev>
In-Reply-To: <354146@nixpkgs.nixlore.dev>
References: <354146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354146#issuecomment-2471190400
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@getchoo re:

```nix
{
  buildInputs = lib.optional stdenv.hostPlatform.isDarwin apple-sdk_11;
}
```

It was mentioned in https://github.com/NixOS/nixpkgs/pull/353439 that is "no longer recommended to propagate an SDK in most circumstances."

Also very small typo you forgot the `.` between `hostPlatform.isDarwin`, also lowercase `i` for the `isDarwin`.
