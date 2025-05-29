From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yaak: added darwin support; fix version
Date: Thu, 29 May 2025 09:53:36 +0000
Message-ID: <409672.c2918893730@nixpkgs.nixlore.dev>
In-Reply-To: <409672@nixpkgs.nixlore.dev>
References: <409672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409672#issuecomment-2918893730
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 409672`
Commit: `69c0260d343e473a52cef6a04cb59045350cb394`

---
### `aarch64-linux`

  :x: 1 package failed to build:

- yaak

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- yaak

---

Error logs: `aarch64-linux`

yaak
<pre>../dist/assets/__vite-browser-external-D7Ct-6yo.js        0.13 kB │ gzip:   0.14 kB
../dist/assets/_requestId-K6OhLk3u.js                     0.38 kB │ gzip:   0.26 kB
../dist/assets/index-EKnaH8-S.js                          0.46 kB │ gzip:   0.27 kB
../dist/assets/index-82UPXLOP.js                          0.46 kB │ gzip:   0.27 kB
../dist/assets/useRequests-FICukdRd.js                    0.65 kB │ gzip:   0.39 kB
../dist/assets/RedirectToLatestWorkspace-BbA66ill.js      0.75 kB │ gzip:   0.47 kB
../dist/assets/useRecentWorkspaces-BOzlG4zW.js            3.15 kB │ gzip:   1.18 kB
../dist/assets/settings-s7QHbDGF.js                      15.93 kB │ gzip:   5.20 kB
../dist/assets/index-CjAdwbV_.js                        361.22 kB │ gzip: 106.92 kB
../dist/assets/index-C0Kq6lqD.js                        526.63 kB │ gzip: 168.77 kB
../dist/assets/index-DVWvHLrO.js                        559.26 kB │ gzip: 160.25 kB
../dist/assets/reveal-COEVSRum.js                     1,193.71 kB │ gzip: 384.98 kB

(!) Some chunks are larger than 500 kB after minification. Consider:
- Using dynamic import() to code-split the application
- Use build.rollupOptions.output.manualChunks to improve chunking: https://rollupjs.org/configuration-options/#output-manualchunks
- Adjust chunk size limit for this warning via build.chunkSizeWarningLimit.
✓ built in 1m 4s
       Error failed to build app:
    - Target aarch64-unknown-linux-gnu does not exist. Please run `rustup target list` to see the available targets.</pre>

----

**Updated**: Apologies for the delay. I’m currently unable to build on `aarch64-linux`.
