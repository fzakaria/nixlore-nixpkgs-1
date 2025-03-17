From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?NixOS_25.05_=E2=80=93_Release_schedule?=
Date: Mon, 17 Mar 2025 21:12:56 +0000
Message-ID: <390768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390768
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, we are @leona-ya and @RossComputerGuy, the [release managers](https://nixos.github.io/release-wiki/Release-Managers.html) for NixOS 25.05 ("Warbler").

We're also happy to work with @NotAShelf and @getchoo, who will be the [release editors](https://nixos.github.io/release-wiki/Release-Editors.html) for this NixOS release.

Below you can find the release calendar up to the planned release at the end of May 2025. If something feels unclear to you, don't hesitate to reach out, we appreciate questions, feedback and suggestions. We are here to guide the process and make sure this will be a great release for all of us. You can contact us in the [release management matrix room](https://matrix.to/#/#nixos-release-management:nixos.org).

These dates might still change a bit. When a step is done, it will be announced under this issue or with a separate GitHub issue or [discourse](https://discourse.nixos.org/) post.

<table>
    <tr>
        <th>Done?</th>
        <th>Date</th>
        <th>Branches Affected</th>
        <th>Events</th>
    </tr>
    <tr>
        <td>✅ #393359 <https://github.com/NixOS/nixpkgs/issues/393359> </td>
        <td>2025-03-26</td>
        <td></td>
        <td>Start discussion about &quot;Feature Freeze &amp; Release Blockers&quot; with ecosystems maintainers</td>
    </tr>
    <tr>
        <td>✅</td>
        <td>2025-04-09</td>
        <td>All branches</td>
        <td>Restrict breaking changes to Release Critical Packages</td>
    </tr>
    <tr>
        <td>✅</td>
        <td>2025-04-23</td>
        <td>All branches</td>
        <td>Restrict all breaking changes: allow only non-breaking updates and Desktop Manager changes</td>
    </tr>
    <tr>
        <td>✅ #403336 <https://github.com/NixOS/nixpkgs/issues/403336></td>
        <td>2025-05-01</td>
        <td>`master`</td>
        <td>Begin Zero Hydra Failures campaign, focus on minimizing regressions in PRs targeting `master`</td>
    </tr>
    <tr>
        <td>✅</td>
        <td>2025-05-05</td>
        <td>`master`</td>
        <td>Merge `staging-next` into `master`</td>
    </tr>
    <tr>
        <td>✅</td>
        <td>2025-05-07</td>
        <td>`staging`</td>
        <td>Begin first `staging-next` cycle. Unrestrict all breaking changes; new changes will not be present in the release</td>
    </tr>
    <tr>
        <td rowspan="2">✅</td>
        <td rowspan="2">2025-05-15</td>
        <td>`master`</td>
        <td>Wait for `staging-next` merge into `master`
    </tr>
    <tr>
        <td>`staging-next`</td>
        <td>Unrestrict all breaking changes; new changes will not be present in the release</td>
    </tr>
    <tr>
        <td rowspan="5">✅</td>
        <td rowspan="5">2025-05-16</td>
        <td>`master`, `release-25.05`</td>
        <td>Perform Branch-off, create release channels, create branchoff tag</td>
    </tr>
    <tr>
        <td>`master`, `release-25.05`</td>
        <td>Fixes need to use the &quot;backport&quot; workflow to arrive in the release</td>
    </tr>
    <tr>
        <td>`master`</td>
        <td>Unrestrict all breaking changes; new changes will not be present in the release</td>
    </tr>
    <tr>
        <td>`release-25.05`</td>
        <td>Prepare for release, finish remaining issues</td>
    </tr>
    <tr>
        <td>`release-25.05`</td>
        <td>Start of beta period (moved from 2025-05-12)</td>
    </tr>
    <tr>
        <td>✅</td>
        <td>2025-05-23</td>
        <td>`release-25.05`</td>
        <td>**Release!** Marks the end of the Zero Hydra Failures campaign.</td>
    </tr>
    <tr>
        <td>✅</td>
        <td>2025-06-01</td>
        <td></td>
        <td>Release Retrospective, everyone is invited to give feedback!</td>
    </tr>
</table>

*Note*: Dates reflected are in [AoE (Anywhere on Earth) time](https://www.timeanddate.com/time/zones/aoe).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/390768
