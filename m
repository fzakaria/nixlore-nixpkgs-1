From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sss: init at 0.1.5
Date: Mon, 23 Dec 2024 20:10:53 +0000
Message-ID: <303178.c2560244188@nixpkgs.nixlore.dev>
In-Reply-To: <303178@nixpkgs.nixlore.dev>
References: <303178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303178#issuecomment-2560244188
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build fails
```
error[E0433]: failed to resolve: use of undeclared crate or module `libwayshot`
 --> crates/sss_cli/./src/shot.rs:4:5
  |
4 | use libwayshot::output::OutputPositioning;
  |     ^^^^^^^^^^ use of undeclared crate or module `libwayshot`
error[E0433]: failed to resolve: use of undeclared crate or module `libwayshot`
 --> crates/sss_cli/./src/shot.rs:6:5
  |
6 | use libwayshot::reexport::Transform;
  |     ^^^^^^^^^^ use of undeclared crate or module `libwayshot`
error[E0432]: unresolved import `libwayshot`
 --> crates/sss_cli/./src/shot.rs:8:5
  |
8 | use libwayshot::{CaptureRegion, WayshotConnection};
  |     ^^^^^^^^^^ use of undeclared crate or module `libwayshot`
Some errors have detailed explanations: E0432, E0433.
For more information about an error, try `rustc --explain E0432`.
```
