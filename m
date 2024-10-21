From: "kpervin" <kpervin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: Wazuh Server/Indexer/Dashboard/Agent
Date: Mon, 21 Oct 2024 13:19:24 +0000
Message-ID: <350236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350236
X-GitHub-Login: kpervin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Wazuh is an open-source security monitoring platform that provides unified security monitoring, threat detection, and incident response. It consists of three main components:

1. Wazuh Server: The core component responsible for collecting, analyzing, and responding to security data from Wazuh agents or external sources. It handles the rule-based processing of alerts and stores the results in the Wazuh indexer.

2. Wazuh Indexer: This component is based on Elasticsearch (or OpenSearch) and is responsible for indexing and storing security data collected by the Wazuh server. It allows for fast search and querying of large amounts of security event data.

3. Wazuh Dashboard: A web-based user interface that provides visualization and management of the data collected and processed by the Wazuh platform. It includes dashboards for monitoring security alerts, agent status, vulnerabilities, and compliance.

**Metadata**

* homepage URL: https://wazuh.com/
* source URL:
  * Server: https://github.com/wazuh/wazuh
  * Indexer: https://github.com/wazuh/wazuh-indexer
  * Dashboard: https://github.com/wazuh/wazuh-dashboard
  * Agent: https://github.com/wazuh/wazuh-agent
* license: GNU Affero General Public License v3.0
* platforms:
  - Linux
  - Windows
  - macOS
  - Solaris
  - AIX
  - HP-UX

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/350236
