From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s_1_28: 1.28.6+k3s1 -> 1.28.6+k3s2
Date: Tue, 13 Feb 2024 17:17:30 +0000
Message-ID: <287834.c1942041589@nixpkgs.nixlore.dev>
In-Reply-To: <287834@nixpkgs.nixlore.dev>
References: <287834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287834#issuecomment-1942041589
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests on this fail with:

```
machine # [  143.796950] k3s[1739]: time="2024-02-13T17:16:25Z" level=fatal msg="Failed to validate golang version: kubernetes golang build version not set - see 'golang: upstream version' in https://github.com/kubernetes/kubernetes/blob/dev/build/dependencies.yaml"
```

This needs the same treatment we have in the #287792 PR presumably
