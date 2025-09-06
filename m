From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] datadog-agent: 7.56.2 -> 7.70.2
Date: Sat, 06 Sep 2025 05:26:23 +0000
Message-ID: <418566.c3260946397@nixpkgs.nixlore.dev>
In-Reply-To: <418566@nixpkgs.nixlore.dev>
References: <418566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418566#issuecomment-3260946397
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Haven't been able to get this working due to this:
```
datadog-agent> # github.com/DataDog/datadog-agent/pkg/logs/tailers/container
datadog-agent> pkg/logs/tailers/container/tailer.go:44:37: undefined: kubelet.KubeUtilInterface
datadog-agent> pkg/logs/tailers/container/tailer.go:46:23: undefined: kubelet.StreamLogOptions
datadog-agent> pkg/logs/tailers/container/tailer.go:49:25: undefined: kubelet.Time
datadog-agent> pkg/logs/tailers/container/tailer.go:116:17: undefined: kubelet.KubeUtilInterface
```
