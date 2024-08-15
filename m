From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kata-runtime: init at 3.7.0
Date: Thu, 15 Aug 2024 23:53:00 +0000
Message-ID: <334274.rc1719127129@nixpkgs.nixlore.dev>
In-Reply-To: <334274.patch.4a8caa04a807@nixpkgs.nixlore.dev>
References: <334274@nixpkgs.nixlore.dev> <334274.patch.4a8caa04a807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334274#discussion_r1719127129
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kata-runtime/package.nix b/pkgs/by-name/ka/kata-runtime/package.nix
> @@ -0,0 +1,104 @@
> +# Derived from https://github.com/colemickens/nixpkgs-kubernetes
> +{
> +  lib,

```suggestion
  lib,
```
The case for alphabetical ordering:

Any newcomer gets alphabetical ordering right *every time*.
Having some 'keywords' at beginning breaks alphabetical order and leads people to not following alphabetical order at all.
There is no consensus on which keywords should come first if not following alphabetical order.
Alphabetical order helps finding duplicated arguments early. It also facilitates look-up.
Alphabetical order is universally known and no other arbitrary criteria is necessary for ordering parameters. Also facilitates automation.
My goal in making this comment is such that you also get to see the beauty of it.
I think, we should standardize in alphabetical order (eventually).

Then, the question become, which kind of alphabetical order (collation). ASCII, uppercase ignored, etc. Then, once we are able to get past that also. I think, we may have the formatter do this for us.

I'm obviously not blocking your PR for this. Just explaining what I believe to be optimal here.
