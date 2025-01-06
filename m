From: "bolives-hax" <bolives-hax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sdk-cpp: disable tests failing on s390x
Date: Mon, 06 Jan 2025 19:27:59 +0000
Message-ID: <346407.c2573769968@nixpkgs.nixlore.dev>
In-Reply-To: <346407@nixpkgs.nixlore.dev>
References: <346407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346407#issuecomment-2573769968
X-GitHub-Login: bolives-hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems as if this now got fixed

 
             The fixed was merged when the crt version was bumped in this [PR](https://github.com/aws/aws-sdk-cpp/commit/a9910a0e30afd93682f98a31bffb08641d834d15). Please update to the latest version of this sdk

_Originally posted by @jmklix in https://github.com/aws/aws-sdk-cpp/issues/3185#issuecomment-2539659212_
