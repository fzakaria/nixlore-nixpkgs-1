From: "pcasaretto" <pcasaretto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] corretto: fix Darwin build
Date: Fri, 01 Mar 2024 18:29:29 +0000
Message-ID: <290808.c1973718009@nixpkgs.nixlore.dev>
In-Reply-To: <290808@nixpkgs.nixlore.dev>
References: <290808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290808#issuecomment-1973718009
X-GitHub-Login: pcasaretto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding "xattr" and "fileset" lead me to:

```
configure: error: XCode tool 'metal' neither found in path nor with xcrun
```

Latest build log: https://gist.github.com/pcasaretto/c7f284a18c13e3b3213d99d6b9b3ab3f
Current wip commit: https://github.com/pcasaretto/nixpkgs/commit/e2534cf8e0d58284b5dfbb596b4834d925807279

Will try to resume over the weekend.
