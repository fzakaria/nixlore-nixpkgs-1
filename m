From: "maixnor" <maixnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediamtx: 1.2.0 -> 1.2.1
Date: Fri, 10 Nov 2023 04:16:29 +0000
Message-ID: <264663.c1805060941@nixpkgs.nixlore.dev>
In-Reply-To: <264663@nixpkgs.nixlore.dev>
References: <264663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264663#issuecomment-1805060941
X-GitHub-Login: maixnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

reviewed, a binary is present. Can't test functionality. Version output of binary matches target.

Quick feedback on my review would be nice. First time reviewing anything.

```
[nix-shell:~/.cache/nixpkgs-review/pr-264663]$ mediamtx
2023/11/10 05:13:09 INF MediaMTX v1.2.1
2023/11/10 05:13:09 WAR configuration file not found (looked in /home/maixnor/.cache/nixpkgs-review/pr-264663/rtsp-simple-server.yml, /home/maixnor/.cache/nixpkgs-review/pr-264663/mediamtx.yml, /usr/local/etc/mediamtx.yml, /usr/etc/mediamtx.yml, /etc/mediamtx/mediamtx.yml), using an empty configuration
2023/11/10 05:13:09 INF [RTSP] listener opened on :8554 (TCP), :8000 (UDP/RTP), :8001 (UDP/RTCP)
2023/11/10 05:13:09 INF [RTMP] listener opened on :1935
2023/11/10 05:13:09 INF [HLS] listener opened on :8888
2023/11/10 05:13:09 INF [WebRTC] listener opened on :8889 (HTTP)
2023/11/10 05:13:09 INF [SRT] listener opened on :8890 (UDP)
^C2023/11/10 05:13:28 INF shutting down gracefully
2023/11/10 05:13:28 INF [SRT] listener is closing
2023/11/10 05:13:28 INF [WebRTC] listener is closing
2023/11/10 05:13:28 INF [HLS] listener is closing
2023/11/10 05:13:28 INF [RTMP] listener is closing
2023/11/10 05:13:28 INF [RTSP] listener is closing
2023/11/10 05:13:28 INF waiting for running hooks

[nix-shell:~/.cache/nixpkgs-review/pr-264663]$ mediamtx --version
v1.2.1
```
