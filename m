From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvme-cli: fix eval
Date: Mon, 30 Oct 2023 03:10:47 +0000
Message-ID: <264224.c1784406921@nixpkgs.nixlore.dev>
In-Reply-To: <264224@nixpkgs.nixlore.dev>
References: <264224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264224#issuecomment-1784406921
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am seeing CI errors which i think are related to this change:
https://gist.github.com/GrahamcOfBorg/67aaad78bbee498733b34f40c389e789
```
error: evaluation aborted with the following error message: 'Failed to evaluate libhugetlbfs-2.23: «unknown-meta»: has an invalid meta attrset:
         - key 'meta.badPlatforms' has invalid value; expected list of (string or attribute set of anything), got
           [
             {
               isStatic = true;
               parsed = { };
             }
             [
               {
                 abi = {
                   _type = "abi";
                   name = "musl";
                 };
               }
               {
[...]
```
