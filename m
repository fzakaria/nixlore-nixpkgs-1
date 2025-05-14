From: "flacks" <flacks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citrix-workspace: 24.11.0.85 -> 25.03.0.66
Date: Wed, 14 May 2025 08:23:59 +0000
Message-ID: <398631.c2879265032@nixpkgs.nixlore.dev>
In-Reply-To: <398631@nixpkgs.nixlore.dev>
References: <398631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398631#issuecomment-2879265032
X-GitHub-Login: flacks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
May 14 04:19:21 ruin citrix-adapter[6255]: Failed to connect with logd.
May 14 04:19:21 ruin citrix-icasessionmgr[6264]: Failed to connect with logd.
May 14 04:19:21 ruin receiver.desktop[6255]: [libprotobuf ERROR /home/jenkins/agent/workspace/XDOPEN_ctxgrpc_master/1.43.0/third_party/protobuf/src/google/protobuf/wire_format_lite.cc:577] String field 'cmapi.v1.LaunchSessionRequest.current_wi' contains invalid UTF-8 data when serializing a protocol buffer. Use the 'bytes' type if you intend to send raw bytes.
May 14 04:19:21 ruin citrix-adapter[6255]: Failed to launch session, error code [13] : error message
```
