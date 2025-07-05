From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "[Backport release-25.05] deploy-rs: 0-unstable-2024-06-12 -> 0-unstable-2025-06-05"
Date: Sat, 05 Jul 2025 10:34:43 +0000
Message-ID: <422682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422682
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#419993

Resolves regression (#422524) but puts deploy-rs back 1 year of updates

<h3>Target `Cargo.lock`</h3>
<h4>Vulnerabilities (9)</h4>
<table>
    <tr>
        <th>Package</th>
        <th>ID</th>
        <th>Severity</th>
        <th>Installed Version</th>
        <th>Fixed Version</th>
    </tr>
    <tr>
        <td>`atty`</td>
        <td>GHSA-g98v-hv3f-hcfr</td>
        <td>LOW</td>
        <td>0.2.14</td>
        <td></td>
    </tr>
    <tr>
        <td>`mio`</td>
        <td>CVE-2024-27308</td>
        <td>HIGH</td>
        <td>0.7.6</td>
        <td>0.8.11</td>
    </tr>
    <tr>
        <td>`mio`</td>
        <td>CVE-2024-27308</td>
        <td>HIGH</td>
        <td>0.8.6</td>
        <td>0.8.11</td>
    </tr>
    <tr>
        <td>`time`</td>
        <td>CVE-2020-26235</td>
        <td>MEDIUM</td>
        <td>0.1.44</td>
        <td>0.2.23</td>
    </tr>
    <tr>
        <td>`tokio`</td>
        <td>CVE-2021-45710</td>
        <td>HIGH</td>
        <td>1.9.0</td>
        <td>1.8.4, 1.13.1</td>
    </tr>
    <tr>
        <td>`tokio`</td>
        <td>CVE-2023-22466</td>
        <td>MEDIUM</td>
        <td>1.9.0</td>
        <td>1.18.4, 1.20.3, 1.23.1</td>
    </tr>
    <tr>
        <td>`tokio`</td>
        <td>GHSA-4q83-7cq4-p6wg</td>
        <td>LOW</td>
        <td>1.9.0</td>
        <td>1.24.2, 1.20.4, 1.18.5</td>
    </tr>
    <tr>
        <td>`tokio`</td>
        <td>GHSA-rr8g-9fpq-6wmg</td>
        <td>LOW</td>
        <td>1.9.0</td>
        <td>1.44.2, 1.38.2, 1.43.1</td>
    </tr>
    <tr>
        <td>`whoami`</td>
        <td>GHSA-w5w5-8vfh-xcjq</td>
        <td>HIGH</td>
        <td>0.9.0</td>
        <td>1.5.0</td>
    </tr>
</table>

---
GitHub: https://github.com/NixOS/nixpkgs/pull/422682
base-commit: c32517e48a87f818766069cbfd1732ead589c947
