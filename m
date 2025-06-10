From: "JulesdeCube" <JulesdeCube@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zen-browser: init at 1.23.4b
Date: Tue, 10 Jun 2025 23:45:00 +0000
Message-ID: <363992.c2960823772@nixpkgs.nixlore.dev>
In-Reply-To: <363992@nixpkgs.nixlore.dev>
References: <363992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363992#issuecomment-2960823772
X-GitHub-Login: JulesdeCube
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I propose that we monitor zen for 4 months so we can see 3 full Firefox releases (I can do it if you want ) .
> 
> If we didn't found any security issue after this periode and that the llvm closure size issue is resolve we could consider that zen as "lean from it's mistake" and is safe to merge (when the mr is ready).

Hello,

here are my conclusion after 4 months:

| firefox version | firefox release date | zen version | zen release date | update time in hours |
| --------------- | -------------------- | ----------- | ---------------- | -------------------- |
| 139.0.4         | 2025-06-10           |             |                  |                      |
| 139.0.1         | 2025-05-29           | 1.12.9b     | 2025-05-30       | 24                   |
| 139.0           | 2025-05-27           | 1.12.9b     | 2025-05-30       | 72                   |
| 138.0.4         | 2025-05-17           | 1.12.6b     | 2025-05-20       | 72                   |
| 138.0.3         | 2025-05-13           | 1.12.4b     | 2025-05-13       | 0                    |
| 138.0.1         | 2025-05-01           | 1.12b       | 2025-05-02       | 24                   |
| 138.0           | 2025-04-29           | 1.11.3b     | 2025-05-02       | 72                   |
| 137.0.2         | 2025-04-15           | 1.11.4b     | 2025-04-18       | 72                   |
| 137.0.1         | 2025-04-08           | 1.11.2b     | 2025-04-09       | 24                   |
| 137.0           | 2025-04-01           | 1.11b       | 2025-04-03       | 48                   |
| 136.0.4         | 2025-03-27           | 1.10.3b     | 2025-03-27       | 0                    |
| 136.0.3         | 2025-03-25           | 1.10.3b     | 2025-03-27       | 48                   |
| 136.0.2         | 2025-03-18           | 1.10b       | 2025-03-18       | 0                    |
| 136.0.1         | 2025-03-11           | 1.9.1b      | 2025-03-11       | 0                    |
| 136.0           | 2025-03-04           | 1.9b        | 2025-03-07       | 72                   |
| 135.0.1         | 2025-02-18           | 1.8b        | 2025-02-21       | 72                   |
| 135.0           | 2025-02-04           | 1.7.5b      | 2025-02-05       | 24                   |

Zen seems to have learn from his mistake and to be able to ship security release into 72 hours.

@Eveeifyeve are you still interest to finish this PR or you want some one to finish it ?

## Sources

- https://zen-browser.app/release-notes/
- https://www.mozilla.org/en-US/firefox/releases/
- https://github.com/zen-browser/desktop/releases
