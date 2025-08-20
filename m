From: "wanderer" <wanderer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildDenoPackage: init
Date: Wed, 20 Aug 2025 10:23:59 +0000
Message-ID: <419255.c3205428300@nixpkgs.nixlore.dev>
In-Reply-To: <419255@nixpkgs.nixlore.dev>
References: <419255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419255#issuecomment-3205428300
X-GitHub-Login: wanderer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we are getting a build error now in https://github.com/masslbs/safewallet-to-beancount

```
      > Running phase: unpackPhase
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > error: Uncaught (in promise) Error: Invalid name@version format (version is required) in: "string" in string "string_decoder@1.3.0"
       >     throw new Error(`Invalid name@version format (version is required) in: "${split[0]}" in string "${fullString}"`);
       >           ^
```

is the underscore in string_decoder causing a problem?
