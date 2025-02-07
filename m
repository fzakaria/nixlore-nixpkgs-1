From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CPEs in package metadata for better vulnerability tracking
Date: Fri, 07 Feb 2025 11:21:58 +0000
Message-ID: <354012.c2642636473@nixpkgs.nixlore.dev>
In-Reply-To: <354012@nixpkgs.nixlore.dev>
References: <354012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354012#issuecomment-2642636473
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

side remark: for glibc it is even the following with version and update property:

wrong:
```
cpe:2.3:a:gnu:glibc:2.40.1::::::
```
correct:
```
cpe:2.3:a:gnu:glibc:2.40:1::::::
```

https://en.wikipedia.org/wiki/Common_Platform_Enumeration
> This is used for update or service pack information. Sometimes referred to as "point releases" or minor versions. The technical difference between version and update will be different for certain vendors and products. Common examples include beta, update4, SP1, and ga (for General Availability), but it is most often left blank.
