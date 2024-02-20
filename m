From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubelet: set kubelet parameters via an intermediate configuration file
Date: Tue, 20 Feb 2024 08:20:42 +0000
Message-ID: <290119.c1953690094@nixpkgs.nixlore.dev>
In-Reply-To: <290119@nixpkgs.nixlore.dev>
References: <290119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290119#issuecomment-1953690094
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It *seems* like the only deprecation warning for the kubelet now is:
```
machine1 # [    9.025319] kubelet[1116]: Flag --pod-infra-container-image has been deprecated, will be removed in a future release. Image garbage collector will get sandbox image information from CRI.
```
