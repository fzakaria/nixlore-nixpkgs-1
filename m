From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] codd: init at 0.1.6
Date: Sun, 12 Jan 2025 19:01:34 +0000
Message-ID: <338660.c2585880567@nixpkgs.nixlore.dev>
In-Reply-To: <338660@nixpkgs.nixlore.dev>
References: <338660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338660#issuecomment-2585880567
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get build failures on darwin like this:

```
       >   test/WritingReadingRepresentationsSpec.hs:16:9:
       >   1) WritingReadingRepresentations, Writing and reading representations, persistRepsToDisk is inverse of readRepsFromDisk
       >        uncaught exception: IOException of type PermissionDenied
       >        /dev/shm: createDirectory: permission denied (Operation not permitted)
       >        (after 1 test)
       >          DbRepsGen {unDbRepsGen = DbRep Null (fromList []) (fromList [("bbix3\225u$\250vj",RoleRep "bbix3\225u$\250vj" (Array [Array []]))])}
```
